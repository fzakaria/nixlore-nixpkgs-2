From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.certifi: init at 2019.11.28
Date: Thu, 24 Jun 2021 22:37:04 +0000
Message-ID: <127453.rc658329891@nixpkgs.nixlore.dev>
In-Reply-To: <127453.rc654976234@nixpkgs.nixlore.dev>
References: <127453@nixpkgs.nixlore.dev> <127453.rc654976234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127453#discussion_r658329891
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

@zeri42 Thank you, your link confirms that as of today there is no known instance of a CA having an issue that would warrant the `knownVulnerabilities` toggle since the version of certifi that is being considered here, and so that reverting updates should not be a security vulnerability :) (though it is only one source, of course)

(And also, even if they were in most cases I'd keep my position: an attacker stealing the private key from a CA is not a reasonable threat model for a normal NixOS user, which is the reason why I wrote my first message)

This being said I'm going to step out of this discussion: I'm only focussed on “`knownVulnerabilities` here would be bad”; there are for sure much better things that could be done by improving stuff in various ways :)
