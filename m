From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce: init at 0.0.10
Date: Tue, 15 Mar 2022 15:48:20 +0000
Message-ID: <162984.c1068145837@nixpkgs.nixlore.dev>
In-Reply-To: <162984@nixpkgs.nixlore.dev>
References: <162984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162984#issuecomment-1068145837
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Eliot00 I think it would be great to add a desktop entry using `copyDesktopItems` and `makeDesktopItem` so that it shows in desktop environments, something along the lines of:
```nix

nativeBuildInputs = [
  <...>
  copyDesktopItems
];

postInstall = ''
  install -Dm0644 $src/extra/images/logo.svg $out/share/icons/hicolor/scalable/apps/lapce.svg
'';

desktopItems = [ (makeDesktopItem {
  name = "lapce";
  exec = "lapce %F";
  icon = "lapce";
  desktopName = "Lapce";
  comment = meta.description;
  genericName = "Code Editor";
  categories = [ "Development" "Utility" "TextEditor" ];
}) ];
```
