From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/pam: use structured settings for PAM configuration
Date: Mon, 30 Nov 2020 18:44:12 +0000
Message-ID: <105098.c735969940@nixpkgs.nixlore.dev>
In-Reply-To: <105098@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098#issuecomment-735969940
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My example wasn't clear, the directive is still explicitly required:

```
services.pam.foo.entries = {
  # I agree these shouldn't be a list, but named attrsets (TODO)
  auth = [{
    control = "include";
    entries = "/foo/bar";
  } {
    control = "include";
    # These entries could be implicitly all auth to reduce boilerplate
    entries = { auth = [ ... ]; };
  }];
```

This way I think it looks quite similar to what you were proposing (except `path` is renamed to `entries`, and supports a string path, or an attrset which will be automatically written to a file and then the store path is included).

I think supporting nested rules via nix expressions is useful, because `substack` has semantic meaning that can't be emulated otherwise. Similarly, supporting nested rules via direct paths is also useful, because people might have pre-written rules they just want to import. In the ideal world everything would be added via nix expressions, but I think this is still useful until all tutorials embrace Nix :smile:
