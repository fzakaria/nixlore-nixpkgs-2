From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Tue, 25 Apr 2023 12:00:29 +0000
Message-ID: <227420.c1521667740@nixpkgs.nixlore.dev>
In-Reply-To: <227420@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#issuecomment-1521667740
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

torchvision's test does not work as follows.
```
$ cat << EOF | LANG=C nix-shell torch-shell.nix --command "python -"
import torch
from torchvision import models, transforms
vgg16 = models.vgg16(pretrained=True).to("cuda:0")

input = torch.zeros([3,32,32],dtype=torch.float32,device="cuda:0")
print(vgg16(input).shape)
EOF

/nix/store/l5yf614rgwc92j2z97v9p4qvv2qn9plr-python3-3.10.10-env/lib/python3.10/site-packages/torchvision/models/_utils.py:208: UserWarning: The parameter 'pretrained' is deprecated since 0.13 and may be removed in the future, please use 'weights' instead.
  warnings.warn(
/nix/store/l5yf614rgwc92j2z97v9p4qvv2qn9plr-python3-3.10.10-env/lib/python3.10/site-packages/torchvision/models/_utils.py:223: UserWarning: Arguments other than a weight enum or `None` for 'weights' are deprecated since 0.13 and may be removed in the future. The current behavior is equivalent to passing `weights=VGG16_Weights.IMAGENET1K_V1`. You can also use `weights=VGG16_Weights.DEFAULT` to get the most up-to-date weights.
  warnings.warn(msg)
Could not load library libcudnn_ops_infer.so.8. Error: libcudnn_ops_infer.so.8: cannot open shared object file: No such file or directory
/tmp/nix-shell-56647-0/rc: line 3: 56662 Aborted                 (core dumped) python -
```
