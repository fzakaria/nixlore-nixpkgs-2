From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/httpd:_provide_a_stable_path_stable_path_?= =?utf-8?q?to_the_configuration_f=E2=80=A6?=
Date: Wed, 12 May 2021 02:31:16 +0000
Message-ID: <122658.c839386871@nixpkgs.nixlore.dev>
In-Reply-To: <122658@nixpkgs.nixlore.dev>
References: <122658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122658#issuecomment-839386871
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think to make this work properly, the httpd-config-reload definition https://github.com/NixOS/nixpkgs/blob/2c3e196475f6c8c51f6408ce9e47427449273e7a/nixos/modules/services/web-servers/apache-httpd/default.nix#L793 will need an update, or we'll never restart httpd when the config changes, which is very confusing.

c.f. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/nginx/default.nix#L865-L886
