From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Wed, 25 Nov 2020 11:04:53 +0000
Message-ID: <94032.c733637809@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-733637809
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a working `src` for the same version that's in the AUR (with everything copied over), if anyone's willing to take over. I'm honestly not too terribly familiar with packaging proprietary, pre-compiled software, although I'm sure I can figure it out if no one's free.
```nix
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

stdenv.mkDerivation rec {
  pname = "davinci-resolve";
  version = "16.2.7-1";

  # TODO: implement
  
  src = runCommandLocal "${pname}-src" rec {
    outputHashMode = "recursive";
    outputHashAlgo = "sha256";
    outputHash = "1bbj7ahz5gzcj5sh1a57a5xajbzyq6q71rahi49w3vwpk46bq3sw";

    impureEnvVars = lib.fetchers.proxyImpureEnvVars;
    
    nativeBuildInputs = [ curl gnused unzip ];

    # ENV VARS
    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

    DOWNLOADID = "9b15a70f5ce1418686be3479612f1134";
    REFERID = "b86a2a4c7a3b4ebfafcc6765f7e3d3a5";
    SITEURL = "https://www.blackmagicdesign.com/api/register/us/download/${DOWNLOADID}";

    USERAGENT = builtins.concatStringsSep " " [
      "User-Agent: Mozilla/5.0 (X11; Linux ${targetPlatform.platform.kernelArch})"
                  "AppleWebKit/537.36 (KHTML, like Gecko)"
                  "Chrome/77.0.3865.75"
                  "Safari/537.36"
    ];

    REQJSON = builtins.concatStringsSep "" [
      ''{'' 
      ''   "firstname": "Arch", ''
      ''   "lastname": "Linux", ''
      ''   "email": "someone@archlinux.org", ''
      ''   "phone": "202-555-0194", ''
      ''   "country": "us", ''
      ''   "state": "New York", ''
      ''   "city": "AUR", ''
      ''   "product": "DaVinci Resolve" ''
      ''}''
    ];
    
  } ''
    REQJSON="$(  printf '%s' "$REQJSON"   | sed 's/[[:space:]]\+/ /g')"
    USERAGENT="$(printf '%s' "$USERAGENT" | sed 's/[[:space:]]\+/ /g')"

    RESOLVEURL=$(curl \
         -s \
         -H 'Host: www.blackmagicdesign.com' \
         -H 'Accept: application/json, text/plain, */*' \
         -H 'Origin: https://www.blackmagicdesign.com' \
         -H "$USERAGENT" \
         -H 'Content-Type: application/json;charset=UTF-8' \
         -H "Referer: https://www.blackmagicdesign.com/support/download/$REFERID/Linux" \
         -H 'Accept-Encoding: gzip, deflate, br' \
         -H 'Accept-Language: en-US,en;q=0.9' \
         -H 'Authority: www.blackmagicdesign.com' \
         -H 'Cookie: _ga=GA1.2.1849503966.1518103294; _gid=GA1.2.953840595.1518103294' \
         --data-ascii "$REQJSON" \
         --compressed \
         "$SITEURL")
    
    curl \
         --retry 3 --retry-delay 3 \
         -H "Host: sw.blackmagicdesign.com" \
         -H "Upgrade-Insecure-Requests: 1" \
         -H "$USERAGENT" \
         -H "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8" \
         -H "Accept-Language: en-US,en;q=0.9" \
         --compressed \
         "$RESOLVEURL" \
         > resolve.zip

    mkdir -p $out
    unzip resolve.zip -d $out
  '';
}
```
