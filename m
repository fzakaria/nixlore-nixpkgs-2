From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.certifi: init at 2019.11.28
Date: Wed, 23 Jun 2021 02:28:04 +0000
Message-ID: <127453.rc656713063@nixpkgs.nixlore.dev>
In-Reply-To: <127453.rc654976234@nixpkgs.nixlore.dev>
References: <127453@nixpkgs.nixlore.dev> <127453.rc654976234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127453#discussion_r656713063
X-GitHub-Login: aszlig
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

Hm, what about re-using the bundle from the `cacert` package instead? This would not only solve this issue but also would consolidate the CA bundle to a single location. For example when writing integration tests involving Python software, one usually needs to not only override `cacert` but also `python*Packages.certifi` to inject testing certificates.
