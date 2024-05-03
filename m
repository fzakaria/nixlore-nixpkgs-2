From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss-plugin-af-readability: init at unstable-2025-10-16
Date: Fri, 03 May 2024 15:25:38 +0000
Message-ID: <257927.c2093240526@nixpkgs.nixlore.dev>
In-Reply-To: <257927@nixpkgs.nixlore.dev>
References: <257927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257927#issuecomment-2093240526
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my full tt-rss nix config:
```nix
tt-rss = {
  enable = true;
  selfUrlPath = "https://tt-rss.lunik.one";
  singleUserMode = true;
  plugins = [ "auth_internal" "auto_assign_labels" ];
  pluginPackages = [ pkgs.tt-rss-plugin-readability ];
  logDestination = "sql";
  database = {
    user = "tt_rss";
    name = "tt_rss";
    passwordFile = config.sops.secrets.tt-rss-db-password.path;
    createLocally = true;
  };
};

```
