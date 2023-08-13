From: "nephalemsec" <nephalemsec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: init at 0.2.0
Date: Sun, 13 Aug 2023 11:45:53 +0000
Message-ID: <219005.c1676333857@nixpkgs.nixlore.dev>
In-Reply-To: <219005@nixpkgs.nixlore.dev>
References: <219005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219005#issuecomment-1676333857
X-GitHub-Login: nephalemsec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Icon is there, but is invisible and non-interactable. Just an empty space.

I cant reproduce your problem sorry. Mine works on MacOS (aarch) and NixOS (x86_64)

There was an update to Feishin (0.3.0), maybe that will fix your issues? The new hashes are as follows:

```
  filename = if stdenv.isDarwin then
    "${appname}-${version}-mac-x64.zip"
  else
    "${appname}-${version}-linux-x64.tar.xz";
  src = fetchurl {
    url =
      "https://github.com/jeffvli/feishin/releases/download/v${version}/${filename}";
    sha256 = if stdenv.isDarwin then
      "sha256-J5LB4uR/NJ6ykiTqBY1VepcLujprgqwpxy7sGD0NtZw="
    else
      "sha256-sl2zM24bb0yBTfCxtNGizp6Yu+L4nj/Uf669zylnPmE=";
  };
```
