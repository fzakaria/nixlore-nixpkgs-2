From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: disable MemoryDenyWriteExecute for pkgs.openresty
Date: Thu, 14 Oct 2021 11:07:01 +0000
Message-ID: <141408.c943252603@nixpkgs.nixlore.dev>
In-Reply-To: <141408@nixpkgs.nixlore.dev>
References: <141408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141408#issuecomment-943252603
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add the test to openresty as `passthru.tests`.

Done.

I wanted to do the following in pkgs/servers/http/nginx/generic.nix but then only the openresty test would run instead of all of them (like it is before this PR).

```nix
{
  passthru = {
    modules = modules;
    tests = {
      inherit (nixosTests) nginx nginx-auth nginx-etag nginx-pubhtml nginx-sandbox nginx-sso;
      variants = lib.recurseIntoAttrs nixosTests.nginx-variants;
      acme-integration = nixosTests.acme;
    };
  } // passthru;
}
```

cc nginx maintainers @thoughtpolice @raskin @fpletz @globin @ajs124
