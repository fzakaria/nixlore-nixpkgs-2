From: "Parasrah" <Parasrah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go-task do not creates expected `task` executable
Date: Thu, 18 Mar 2021 15:56:22 +0000
Message-ID: <116555.c802042862@nixpkgs.nixlore.dev>
In-Reply-To: <116555@nixpkgs.nixlore.dev>
References: <116555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116555#issuecomment-802042862
X-GitHub-Login: Parasrah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@endorama yeah for sure, this is an trimmed down overlay that I use in one of my projects:

```
self: super:
{
  go-task =
    super.buildGoModule
      rec {
        pname = "go-task";
        version = "3.2.2";

        src = super.fetchFromGitHub {
          owner = pname;
          repo = "task";
          rev = "v${version}";
          sha256 = "0x94z023rsl7h9prw0i4zkwb5xf2frjz8f15mmcknw48r9ymw598";
        };

        vendorSha256 = "05sh4jbva23ggg2viknl49bwgkhf8dfvsv3rqkl4wwi9ag64qgha";

        doCheck = false;

        subPackages = [ "cmd/task" ];

        buildFlagsArray = [
          "-ldflags=-s -w -X main.version=${version}"
        ];

        meta = with super.lib; {
          homepage = "https://taskfile.dev/";
          description = "A task runner / simpler Make alternative written in Go";
          license = licenses.mit;
          maintainers = with maintainers; [ parasrah ];
        };
      };
    }
```

There is likely a shorter way to do this, but I was in a rush at the time and this works.

[This](https://search.nixos.org/options?channel=20.09&show=nixpkgs.overlays&from=0&size=50&sort=relevance&query=nixpkgs) shows how to apply an overlay like this on `NixOS`. [This](https://nixos.wiki/wiki/Overlays) is also a good resource.

That said it sounds like it would be okay for you to remove that `postInstall` hook that changes the binary name, I would have preferred to have it remain `task` as well.
