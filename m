From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.bpycv: 0.2.43 -> 0.3.6
Date: Sun, 05 Mar 2023 14:05:53 +0000
Message-ID: <219545.c1455101837@nixpkgs.nixlore.dev>
In-Reply-To: <219545@nixpkgs.nixlore.dev>
References: <219545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219545#issuecomment-1455101837
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved :+1: 

Tested with the following code:


```nix
let
  nixpkgs = builtins.fetchTarball https://github.com/r-ryantm/nixpkgs/archive/353859c8fb494a5c99ba61266605181347f0eb0a.tar.gz;
  pkgs = import nixpkgs {};
in pkgs.mkShell {
  buildInputs = with pkgs; [
    python3Packages.bpycv
    python3Packages.matplotlib
    blender
  ];
}
```

```python
from matplotlib import pyplot as plt
import bpycv
import bpy

bpy.data.objects['Cube']['inst_id'] = 100

data = bpycv.render_data()
print(data)

plt.imshow(data['image'])
plt.show()
plt.imshow(data['inst'])
plt.show()
plt.imshow(data['depth'])
plt.show()


```

Edit 1: They added more features, but so far we are still using an older version because it solves the problem. It seems those are mostly related with the render_data function that now returns many more data than just the instance segmentation and the render.
