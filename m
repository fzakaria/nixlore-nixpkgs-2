From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TandoorRecipes: failing to save images (to sql database)
Date: Fri, 07 Feb 2025 22:04:36 +0000
Message-ID: <200219.c2644213128@nixpkgs.nixlore.dev>
In-Reply-To: <200219@nixpkgs.nixlore.dev>
References: <200219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200219#issuecomment-2644213128
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `GUNICORN_MEDIA=1` fixed images for me:

```
services.tandoor-recipes.extraConfig = {
  GUNICORN_MEDIA = "1";
};
```

Tandoor's default configuration assumes that you have an external HTTP server (e.g. nginx) handling uploaded files.
