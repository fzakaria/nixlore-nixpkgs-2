From: "zeri42" <zeri42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.certifi: init at 2019.11.28
Date: Tue, 22 Jun 2021 22:42:53 +0000
Message-ID: <127453.rc656630130@nixpkgs.nixlore.dev>
In-Reply-To: <127453.rc654976234@nixpkgs.nixlore.dev>
References: <127453@nixpkgs.nixlore.dev> <127453.rc654976234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127453#discussion_r656630130
X-GitHub-Login: zeri42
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

easy. Some CA get's their private key stolen and now the thief can issue new certificates. Alternatively (way more common) the CA is seen to be not trustworthy due to weird behavior or bogus certificates issued by it. CAs that are not trustworthy or compromised might issue certificates that can be used to stage successful man-in-the-middle attacks. This impacts all tls secured communication that uses a certificate store that includes this CA (passwords/downloads/...). Unless you have support for OCSP, revocation is done via two ways:

1. certificate revocation lists (that are sparely used). In this case the issuing CA revokes the compromised CA and publishes a file that includes this information. 
2. removing the CA from certificate stores like this one.  The only way to handle compromised self-signed CA.
Hence keeping the certificate store up to date is important.

For reference: https://sslmate.com/certspotter/failures
