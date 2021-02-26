From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_No_such_schema_=E2=80=9Corg.gnome.mutter=E2=80=9D?=
Date: Fri, 26 Feb 2021 22:40:53 +0000
Message-ID: <114514.c786933710@nixpkgs.nixlore.dev>
In-Reply-To: <114514@nixpkgs.nixlore.dev>
References: <114514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114514#issuecomment-786933710
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS avoids installing data of libraries globally. That includes GSettings schemas.

You can get the schemas into scope manually using `env GSETTINGS_SCHEMA_DIR=$(nix-instantiate -I nixpkgs=$HOME/Projects/nixpkgs --eval --json -E 'with import <nixpkgs> { }; glib.passthru.getSchemaPath gnome3.mutter' | jq --raw-output) gsettings set org.gnome.mutter experimental-features '["scale-monitor-framebuffer"]'`.

Or you could try to write into the dconf database directly (without validation against schema): `dconf write /org/gnome/mutter/experimental-features "['scale-monitor-framebuffer']"`

See also https://github.com/NixOS/nixpkgs/issues/33277#issuecomment-354689755.
