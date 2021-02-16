From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sagemaker
Date: Tue, 16 Feb 2021 21:00:23 +0000
Message-ID: <113338.c780114661@nixpkgs.nixlore.dev>
In-Reply-To: <113338@nixpkgs.nixlore.dev>
References: <113338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113338#issuecomment-780114661
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaging works for me :D

```
λ nix-shell -p python3 -p python3Packages.sagemaker -I nixpkgs=/opt/dev/upstream_nix/

[nix-shell:/opt/dev/upstream_nix]$ python3
Python 3.8.7 (default, Dec 21 2020, 17:18:55) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from sagemaker.predictor import Predictor
pandas failed to import. Analytics features will be impaired or broken.
>>> from sagemaker.serializers import JSONSerializer
>>> predictor = Predictor("my-endpoint", serializer=JSONSerializer())
>>> predictor.predict({'command':'boo iexsjdkhlfhasdlkfjhakldhfaskdjhf'})
b'{\n    "outputs": [\n        [\n            0.0182475262\n        ]\n    ]\n}'
>>> 
```
