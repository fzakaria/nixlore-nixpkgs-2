From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asn: init at 0.72.1
Date: Sun, 21 Aug 2022 12:24:27 +0000
Message-ID: <187614.rc950837560@nixpkgs.nixlore.dev>
In-Reply-To: <187614.rc950752239@nixpkgs.nixlore.dev>
References: <187614@nixpkgs.nixlore.dev> <187614.rc950752239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187614#discussion_r950837560
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/asn/default.nix b/pkgs/applications/networking/asn/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    install -Dv asn "$out/bin/asn"
> +
> +    wrapProgram $out/bin/asn \
> +      --prefix PATH : "${lib.makeBinPath [ curl whois bind mtr jq ipcalc grepcidr nmap aha ]}"
> +  '';
> +
> +  meta = {
> +    description = "ASN / RPKI validity / BGP stats / IPv4v6 / Prefix / URL / ASPath / Organization / IP reputation / IP geolocation / IP fingerprinting / Network recon / lookup API server / Web traceroute server";

Agreed. I wasn't sure what to do with it, hope the change is better.
