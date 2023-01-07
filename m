From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnord: init at 0.1.10
Date: Sat, 07 Jan 2023 02:56:15 +0000
Message-ID: <208333.rc1063942669@nixpkgs.nixlore.dev>
In-Reply-To: <208333.rc1059488315@nixpkgs.nixlore.dev>
References: <208333@nixpkgs.nixlore.dev> <208333.rc1059488315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208333#discussion_r1063942669
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/wgnord/default.nix b/pkgs/applications/networking/wgnord/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    install -Dm755 ${pname} -t $out/bin/
> +    install -Dm 644 countries.txt -t $out/share/
> +    install -Dm 644 countries_iso31662.txt -t $out/share/
> +    wrapProgram $out/bin/${pname} --prefix PATH : ${lib.makeBinPath [
> +      coreutils

> should we be pushing maintainers to patch relative and bare paths to absolute paths into all binary executions?

This is, at least for Bash/POSIX Shell, what https://github.com/abathur/resholve exists to do. Its Nixpkgs API isn't in the manual yet, but it is described at https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/misc/resholve/README.md

Your call, as maintainer/packager, but I made a quick example atop your PR:

https://github.com/abathur/nixpkgs/commit/d6030d4be4a6c8fb084f617d9991b5211405596e

And for reference, the ~resholved script:
```console
$ cat /nix/store/h76vnv7h9lv3n0v10qfiicx81yb4n3vv-wgnord-0.1.10/bin/wgnord 
#!/nix/store/4xw8n979xpivdc46a9ndcvyhwgif00hz-bash-5.1-p16/bin/sh
alias query="/nix/store/m2h1p50yvcq5j9b3hkrwqnmrr9pbkzpz-curl-7.86.0-bin/bin/curl -s -H 'User-Agent: NordApp Linux 3.12.0 Linux 5.4.0-58-generic'"
alias print="printf \"\033[32m%s\n\033[0m\""
alias print_error="printf \"\033[31m%s\n\033[0m\""
host="api.nordvpn.com"
conf_dir=/var/lib/wgnord
check_root() {
	if [ "$(/nix/store/h8gvq6r4hgpa71h44dmg9qfx03mj81sv-coreutils-9.1/bin/id -u)" -ne 0 ]; then
		echo "This script must be run as root"
		exit 1
	fi
}
login() {
	[ -z "$1" ] && help
	pass="$2"
	if [ -z "$pass" ]; then
		printf "Enter password: "
		/nix/store/h8gvq6r4hgpa71h44dmg9qfx03mj81sv-coreutils-9.1/bin/stty -echo
		read pass
		/nix/store/h8gvq6r4hgpa71h44dmg9qfx03mj81sv-coreutils-9.1/bin/stty echo
		echo
	fi
	print "Logging in..."
	umask 027
	/nix/store/vw9lf2d0cfw92dsascyv7q1l5w260r2g-jq-1.6-bin/bin/jq -njc "{username: \"$1\", password: \"$(echo "$pass" | /nix/store/5dv5cq1lwvsijr9p16p2kp79g1dbajk3-gnused-4.8/bin/sed 's/"/\\"/g')\"}" > $conf_dir/account.json
	get_token
	get_credentials
}
get_token() {
	print "Getting new access token..."
	query "https://$host/v1/users/tokens" -d "@$conf_dir/account.json" -H "Content-Type: application/json" > $conf_dir/token.json
	err="$(/nix/store/vw9lf2d0cfw92dsascyv7q1l5w260r2g-jq-1.6-bin/bin/jq -er '.errors.message' $conf_dir/token.json)" && { print_error "Error getting token: $err"; exit 1; }
}
get_credentials() {
	print "Getting server credentials..."
	token_date=$(/nix/store/h8gvq6r4hgpa71h44dmg9qfx03mj81sv-coreutils-9.1/bin/date -d "$(/nix/store/vw9lf2d0cfw92dsascyv7q1l5w260r2g-jq-1.6-bin/bin/jq -r '.expires_at' $conf_dir/token.json)" --utc +%s)
	current_date=$(/nix/store/h8gvq6r4hgpa71h44dmg9qfx03mj81sv-coreutils-9.1/bin/date --utc +%s)
	[ "$current_date" -ge $((token_date-60)) ] && get_token
	auth_token="$(printf "%s" "token:$(/nix/store/vw9lf2d0cfw92dsascyv7q1l5w260r2g-jq-1.6-bin/bin/jq -j '.token' $conf_dir/token.json)" | /nix/store/h8gvq6r4hgpa71h44dmg9qfx03mj81sv-coreutils-9.1/bin/base64 -w 0)"
	query "https://$host/v1/users/services/credentials" -H "Content-Type: application/json" -H "Authorization: Basic $auth_token" > $conf_dir/credentials.json
	err="$(/nix/store/vw9lf2d0cfw92dsascyv7q1l5w260r2g-jq-1.6-bin/bin/jq -er '.errors.message' $conf_dir/credentials.json)" && { print_error "Error getting credentials: $err"; exit 1; }
}
get_country_code() {
    buf="$(/nix/store/bcvccw6y9bfil6xrl5j7psza7hnd16ry-gnugrep-3.7/bin/grep -i "^$1	" -m 1 /nix/store/8pc71rrw00qksrz9l6x313i4xjlw0zp4-wgnord-unresholved-0.1.10/share/countries_iso31662.txt | /nix/store/h8gvq6r4hgpa71h44dmg9qfx03mj81sv-coreutils-9.1/bin/cut -d "	" -f 2)"
    [ -z "$buf" ] && buf="$(/nix/store/bcvccw6y9bfil6xrl5j7psza7hnd16ry-gnugrep-3.7/bin/grep -i "$1" -m 1 /nix/store/8pc71rrw00qksrz9l6x313i4xjlw0zp4-wgnord-unresholved-0.1.10/share/countries.txt | /nix/store/h8gvq6r4hgpa71h44dmg9qfx03mj81sv-coreutils-9.1/bin/cut -d "	" -f 2)"
    echo "$buf"
}
connect() {
	out_file=/etc/wireguard/wgnord.conf
	OPTIND=2
	while getopts "fno:" o; do case "$o" in
		f) force=1 ;;
		n) dont_act=1 ;;
		o) out_file="$OPTARG" ;;
		*) exit 1 ;;
	esac done
	[ -z "$1" ] && help
	print "Finding best server..."
	if [ $force ] || [ ! -f $conf_dir/coords.json ] && [ ! $dont_act ]; then
		is_connected && disconnect
		insights="$(query "https://$host/v1/helpers/ips/insights")"
		longitude="$(echo "$insights" | /nix/store/vw9lf2d0cfw92dsascyv7q1l5w260r2g-jq-1.6-bin/bin/jq -j '.longitude')"
		latitude="$(echo "$insights" | /nix/store/vw9lf2d0cfw92dsascyv7q1l5w260r2g-jq-1.6-bin/bin/jq -j '.latitude')"
		/nix/store/vw9lf2d0cfw92dsascyv7q1l5w260r2g-jq-1.6-bin/bin/jq -njc "{longitude: $longitude, latitude: $latitude}" > $conf_dir/coords.json
	else
		longitude="$(/nix/store/vw9lf2d0cfw92dsascyv7q1l5w260r2g-jq-1.6-bin/bin/jq -er '.longitude' $conf_dir/coords.json)"
		latitude="$(/nix/store/vw9lf2d0cfw92dsascyv7q1l5w260r2g-jq-1.6-bin/bin/jq -er '.latitude' $conf_dir/coords.json)"
	fi
	country_code="$(get_country_code "$1")"
	recommendations="$(query "https://$host/v1/servers/recommendations?limit=20&filters%5Bservers.status%5D=online&filters%5Bservers_technologies%5D=35&filters%5Bservers_technologies%5D%5Bpivot%5D%5Bstatus%5D=online&fields%5Bservers.id%5D&fields%5Bservers.name%5D&fields%5Bservers.hostname%5D&fields%5Bservers.station%5D&fields%5Bservers.status%5D&fields%5Bservers.load%5D&fields%5Bservers.created_at%5D&fields%5Bservers.groups.id%5D&fields%5Bservers.groups.title%5D&fields%5Bservers.technologies.id%5D&fields%5Bservers.technologies.metadata%5D&fields%5Bservers.technologies.pivot.status%5D&fields%5Bservers.specifications.identifier%5D&fields%5Bservers.specifications.values.value%5D&fields%5Bservers.locations.country.name%5D&fields%5Bservers.locations.country.code%5D&fields%5Bservers.locations.country.city.name%5D&fields%5Bservers.locations.country.city.latitude%5D&fields%5Bservers.locations.country.city.longitude%5D&coordinates%5Blongitude%5D=$longitude&coordinates%5Blatitude%5D=$latitude&fields%5Bservers.ips%5D&filters%5Bcountry_id%5D=$country_code")"
	server_name="$(echo "$recommendations" | /nix/store/vw9lf2d0cfw92dsascyv7q1l5w260r2g-jq-1.6-bin/bin/jq -j '.[0] | .name')"
	server_hostname="$(echo "$recommendations" | /nix/store/vw9lf2d0cfw92dsascyv7q1l5w260r2g-jq-1.6-bin/bin/jq -j '.[0] | .hostname')"
	server_ip="$(echo "$recommendations" | /nix/store/vw9lf2d0cfw92dsascyv7q1l5w260r2g-jq-1.6-bin/bin/jq -j '.[0] | .ips[0].ip.ip')"
	server_pubkey="$(echo "$recommendations" | /nix/store/vw9lf2d0cfw92dsascyv7q1l5w260r2g-jq-1.6-bin/bin/jq -j '.[0] | .technologies[] | select(.metadata[0].name == "public_key") | .metadata[0].value')"
	privkey="$(/nix/store/vw9lf2d0cfw92dsascyv7q1l5w260r2g-jq-1.6-bin/bin/jq -j '.nordlynx_private_key' $conf_dir/credentials.json)"
	/nix/store/5dv5cq1lwvsijr9p16p2kp79g1dbajk3-gnused-4.8/bin/sed -e "s|PRIVKEY|$privkey|" -e "s|SERVER_PUBKEY|$server_pubkey|" -e "s|SERVER_IP|$server_ip|" $conf_dir/template.conf > "$out_file"
	if [ ! $dont_act ]; then
		print "Connecting to $server_hostname ($server_name)..."
		if is_connected; then
			/nix/store/asdp7lnwclv2s08ajm0v6srmwc1wpv09-wireguard-tools-1.0.20210914/bin/wg-quick strip wgnord | /nix/store/asdp7lnwclv2s08ajm0v6srmwc1wpv09-wireguard-tools-1.0.20210914/bin/wg setconf wgnord /dev/stdin
			/nix/store/asdp7lnwclv2s08ajm0v6srmwc1wpv09-wireguard-tools-1.0.20210914/bin/wg set wgnord fwmark 0xca6c
		else
			/nix/store/asdp7lnwclv2s08ajm0v6srmwc1wpv09-wireguard-tools-1.0.20210914/bin/wg-quick up wgnord
		fi && print "Connected successfully!"
	fi
}
disconnect() {
	print "Disconnecting..."
	/nix/store/asdp7lnwclv2s08ajm0v6srmwc1wpv09-wireguard-tools-1.0.20210914/bin/wg-quick down wgnord
}
is_connected() {
	/nix/store/vs4303zaqb1grq6kgf2z7wsjzlrz71xy-iproute2-6.0.0/bin/ip link show wgnord > /dev/null 2>&1
	return
}
help() { /nix/store/h8gvq6r4hgpa71h44dmg9qfx03mj81sv-coreutils-9.1/bin/cat << EOF
Usage: wgnord [ l(ogin) | c(onnect) | d(isconnect) | g(et_credentials) ]

login:
    wgnord l "john.smith@example.com" "verysecurepassword"
    If the password was omitted it will be read from stdin
connect:
    wgnord c france
    -f            Refresh cached longitude/latitude
    -n            Don't connect
    -o out.conf   Write config to different file
disconnect:
    wgnord d
get_credentials:
    wgnord g
    This typically isn't needed. You can try running this if the connection fails

wgnord's files are in $conf_dir, edit template.conf to change Wireguard options
EOF
	exit
}

case $1 in
	l|login) check_root; login "$2" "$3" ;;
	c|connect) check_root; shift; connect "$@" ;;
	d|disconnect) check_root; disconnect ;;
	g|get_credentials) check_root; get_credentials ;;
	*) help ;;
esac

### resholve directives (auto-generated) ## format_version: 3
# resholve: fix aliases
# resholve: keep /nix/store/5dv5cq1lwvsijr9p16p2kp79g1dbajk3-gnused-4.8/bin/sed
# resholve: keep /nix/store/asdp7lnwclv2s08ajm0v6srmwc1wpv09-wireguard-tools-1.0.20210914/bin/wg
# resholve: keep /nix/store/asdp7lnwclv2s08ajm0v6srmwc1wpv09-wireguard-tools-1.0.20210914/bin/wg-quick
# resholve: keep /nix/store/bcvccw6y9bfil6xrl5j7psza7hnd16ry-gnugrep-3.7/bin/grep
# resholve: keep /nix/store/h8gvq6r4hgpa71h44dmg9qfx03mj81sv-coreutils-9.1/bin/base64
# resholve: keep /nix/store/h8gvq6r4hgpa71h44dmg9qfx03mj81sv-coreutils-9.1/bin/cat
# resholve: keep /nix/store/h8gvq6r4hgpa71h44dmg9qfx03mj81sv-coreutils-9.1/bin/cut
# resholve: keep /nix/store/h8gvq6r4hgpa71h44dmg9qfx03mj81sv-coreutils-9.1/bin/date
# resholve: keep /nix/store/h8gvq6r4hgpa71h44dmg9qfx03mj81sv-coreutils-9.1/bin/id
# resholve: keep /nix/store/h8gvq6r4hgpa71h44dmg9qfx03mj81sv-coreutils-9.1/bin/stty
# resholve: keep /nix/store/m2h1p50yvcq5j9b3hkrwqnmrr9pbkzpz-curl-7.86.0-bin/bin/curl
# resholve: keep /nix/store/vs4303zaqb1grq6kgf2z7wsjzlrz71xy-iproute2-6.0.0/bin/ip
# resholve: keep /nix/store/vw9lf2d0cfw92dsascyv7q1l5w260r2g-jq-1.6-bin/bin/jq
```
Aside: PATH wrapping is still a fine approach and is even essential for some scripts. resholve does what it can, but Shell is incredibly dynamic/complex.
