From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-04-30
Date: Mon, 22 Mar 2021 01:28:58 +0000
Message-ID: <115011.c803704570@nixpkgs.nixlore.dev>
In-Reply-To: <115011@nixpkgs.nixlore.dev>
References: <115011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115011#issuecomment-803704570
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of doing this:

```sh
mkdir -p $out/share/icons/hicolor/scalable/apps
cp $icon $out/share/icons/hicolor/scalable/apps/kakoune.svg

mkdir -p $out/share/applications
cp share/kcr/applications/kakoune.desktop $out/share/applications
```

You can do:

```sh
install -Dm444 $icon $out/share/icons/hicolor/scalable/apps/${icon.name}
install -Dm444 t $out/share/applications share/kcr/applications/kakoune.desktop 
```

It's just less code and easier to read.
