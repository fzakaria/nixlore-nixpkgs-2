From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.certifi: init at 2019.11.28
Date: Sun, 20 Jun 2021 19:08:22 +0000
Message-ID: <127453.rc654976234@nixpkgs.nixlore.dev>
In-Reply-To: <127453.r687933093@nixpkgs.nixlore.dev>
References: <127453@nixpkgs.nixlore.dev> <127453.r687933093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127453#discussion_r654976234
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certifi/2019.11.28.nix b/pkgs/development/python-modules/certifi/2019.11.28.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://certifi.io/";
> +    description = "Python package for providing Mozilla's CA Bundle";
> +    license = licenses.isc;
> +    maintainers = with maintainers; [ ]; # NixOps team
> +    knownVulnerabilities = [
> +      "Python 2 supported for certifi ended in 2019 and shipping an outdated certificate store carries a non-negligble risk"

Can anyone describe an actual threat model based on “shipping an outdated certificate store”? I can't think of any that would actually be a problem for normal users, and non-normal users already have much worse to worry about.

IMO adding `knownVulnerabilities` when there are no actually known vulnerabilities only makes people more used to working around it, especially for a package as advertised as nixops, and so is a net negative for the security of NixOS users.

Now, if there were some specific known vulnerability (eg. “this CA that was there in 2019 was removed after having issued malicious certificates that can still be used”), I would totally understand this item; but IMO as currently described this is lacking motivation and it'd be better to have no knownVulnerabilities than this one.
