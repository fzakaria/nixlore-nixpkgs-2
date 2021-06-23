From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.certifi: init at 2019.11.28
Date: Wed, 23 Jun 2021 12:11:13 +0000
Message-ID: <127453.rc657032545@nixpkgs.nixlore.dev>
In-Reply-To: <127453.rc654976234@nixpkgs.nixlore.dev>
References: <127453@nixpkgs.nixlore.dev> <127453.rc654976234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127453#discussion_r657032545
X-GitHub-Login: tollb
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

The approach suggested by @aszlig may also be applicable to the boto 2.49.0 package, as I believe it has an embedded cacert file that is even further out-of-date: https://raw.githubusercontent.com/boto/boto/2.49.0/boto/cacerts/cacerts.txt. I'm not certain when this embedded cacerts.txt is used by boto versus the one provided by python2Packages.certifi.

If someone can confirm that boto's embedded cacerts.txt is actually used (especially through nixops 1.7), we might want to add a knownVulnerabilities to the boto package as well -- for consistency with python2Packages.certifi. Or, provide updated certificates in both packages. I took a quick look at arch and debian to see if they had updated the certs in their boto 2.49.0 packages, and it doesn't seem that they have. So, maybe I am mistaken.
