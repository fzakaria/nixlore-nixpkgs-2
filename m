From: "tnichols217" <tnichols217@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: update payload request and URL of download
Date: Sun, 30 Jul 2023 18:34:13 +0000
Message-ID: <246074.c1657237962@nixpkgs.nixlore.dev>
In-Reply-To: <246074@nixpkgs.nixlore.dev>
References: <246074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246074#issuecomment-1657237962
X-GitHub-Login: tnichols217
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heres the curl script, edit it to get what you want out of it:

```sh

DOWNLOADID="6449dc76e0b845bcb7399964b00a3ec4"
REFERID="263d62f31cbb49e0868005059abcb0c9"
SITEURL="https://www.blackmagicdesign.com/api/register/us/download/$DOWNLOADID"

USERAGENT="User-Agent: Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/77.0.3865.75 Safari/537.36"

REQJSON="{\"city\":\"Utrecht\",\"country\":\"nl\",\"email\":\"someone@nixos.org\",\"firstname\":\"NixOS\",\"lastname\":\"Linux\",\"phone\":\"+31 71 452 5670\",\"product\":\"DaVinci Resolve\",\"state\":\"Province of Utrecht\",\"street\":\"Hogeweide 346\"}"

RESOLVEURL=$(curl \
          --silent \
          --header 'Host: www.blackmagicdesign.com' \
          --header 'Accept: application/json, text/plain, */*' \
          --header 'Origin: https://www.blackmagicdesign.com' \
          --header "$USERAGENT" \
          --header 'Content-Type: application/json;charset=UTF-8' \
          --header "Referer: https://www.blackmagicdesign.com/support/download/$REFERID/Linux" \
          --header 'Accept-Encoding: gzip, deflate, br' \
          --header 'Accept-Language: en-US,en;q=0.9' \
          --header 'Authority: www.blackmagicdesign.com' \
          --header 'Cookie: _ga=GA1.2.1849503966.1518103294; _gid=GA1.2.953840595.1518103294' \
          --data-ascii "$REQJSON" \
          --compressed \
          "$SITEURL")
          
echo $RESOLVEURL
          
curl \
          --retry 3 --retry-delay 3 \
          --header "Host: sw.cloud.blackmagicdesign.com" \
          --header "Upgrade-Insecure-Requests: 1" \
          --header "$USERAGENT" \
          --header "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8" \
          --header "Accept-Language: en-US,en;q=0.9" \
          --compressed \
          "$RESOLVEURL"

```
