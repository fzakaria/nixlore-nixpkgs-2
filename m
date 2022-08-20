From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asn: init at 0.72.1
Date: Sat, 20 Aug 2022 23:07:55 +0000
Message-ID: <187614.rc950752239@nixpkgs.nixlore.dev>
In-Reply-To: <187614.patch.87f8b1d685fe@nixpkgs.nixlore.dev>
References: <187614@nixpkgs.nixlore.dev> <187614.patch.87f8b1d685fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187614#discussion_r950752239
X-GitHub-Login: SuperSandro2000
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

That is a bit long for description. Can we shorten this and move the full list into longDescription?
