From: "catouc" <catouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-plugin-docs: init at v0.16.0
Date: Sat, 19 Aug 2023 20:36:43 +0000
Message-ID: <249387.c1685106527@nixpkgs.nixlore.dev>
In-Reply-To: <249387@nixpkgs.nixlore.dev>
References: <249387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249387#issuecomment-1685106527
X-GitHub-Login: catouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I made a lot of the patches work, but it seem that something is probably ending in a circular dependency on the postInstall wrapper:

```
error: output '/nix/store/m6cwwqfnvw3z1prxzhlfp3f9bpgjx9ky-terraform-plugin-docs-0.16.0' is not allowed to refer to the following paths:
         /nix/store/l9n531fcx4grk3wvfbigya3p66scj61h-go-1.20.6
```

@anthonyroussel Any ideas on if I may have missed something? I purposely left the commits separate, once we have a working setup I'd squash the history together but for debugging it's probably nicer to have commits separate.
