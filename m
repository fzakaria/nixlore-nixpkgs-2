From: "Oro" <Oro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rofi-blocks: init at 2020-07-09
Date: Fri, 10 Jul 2020 16:46:58 +0000
Message-ID: <92858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92858
X-GitHub-Login: Oro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Adding new plugin for rofi, took inspiration from both `rofi-emoji` and `rofi-calc`.

Tested it with homemanager ala
```nix
  programs.rofi.package = pkgs.rofi.override { plugins = [ pkgs.rofi-blocks ]; };
```
and one example script from upstream, [top_basic.sh](https://github.com/OmarCastro/rofi-blocks/blob/master/examples/top_basic.sh) (with corrected shebang)
``` bash
#!/usr/bin/env bash

toLinesJson(){
	echo "$1" | sed -e 's/\\/\\\\/g' -e 's/\"/\\"/g' -e 's/.*/"&"/' | paste -sd "," -
}

toStringJson(){
	echo "$1" | sed -e 's/\\/\\\\/g' -e 's/\"/\\"/g' -e '$!s/.*/&\\n/' | paste -sd "" -
}

execTop(){
	echo '{"prompt": "search"}'; 
	top -c -b | while IFS= read -r line; do
		TOP="$line"
		while true; do
			IFS= read -t 0.01 -r line;
			VAR=$?
			if ((VAR == 0)); then # read another line successfully
				TOP="$TOP"$'\n'"$line"
			elif (( VAR > 128 )); then # timeout happened
				break;
			else # any other reason
				exit
			fi
		done
		TOP="$(sed '/./,$!d' <<< "$TOP")"
		TOP_INFO="$(sed -n '1,/^\s*PID/p' <<< "$TOP")"
		TOP_PIDLIST="$(sed '1,/^\s*PID/d' <<< "$TOP")"
		JSON_LINES="$(toLinesJson "$TOP_PIDLIST")"
		JSON_MESSAGE="$(toStringJson "$TOP_INFO")"
		printf '{"message": "%s","lines":[%s]}\n' "$JSON_MESSAGE" "$JSON_LINES"
	done
}

execTop | rofi -modi blocks -show blocks "$@"
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92858
base-commit: 75ee18766ac52a97df1dc55a11a2d44cb0e68d0e
