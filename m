From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib-bin: 0.1.71 -> 0.1.75
Date: Sat, 05 Feb 2022 01:19:27 +0000
Message-ID: <158186.c1030486912@nixpkgs.nixlore.dev>
In-Reply-To: <158186@nixpkgs.nixlore.dev>
References: <158186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158186#issuecomment-1030486912
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting really weird behavior with jaxlib in combination with tensorflow-datasets. Consider `convbug.py`,
```python
import jax.numpy as jnp
from flax import linen as nn
from jax import random

model = nn.Conv(features=1, kernel_size=(3, 3), strides=(1, 1))
params = model.init(random.PRNGKey(123), jnp.zeros((1, 32, 32, 3)))
```
Running this works just fine. But now consider a slight variation:
```python
import jax.numpy as jnp
import tensorflow_datasets as tfds
from flax import linen as nn
from jax import random

# See https://github.com/tensorflow/tensorflow/issues/53831.
train_ds = tfds.load("cifar10", split="train", as_supervised=True)

model = nn.Conv(features=1, kernel_size=(3, 3), strides=(1, 1))
params = model.init(random.PRNGKey(123), jnp.zeros((1, 32, 32, 3)))
```
This fails to find cuDNN! 
```
Original error: UNIMPLEMENTED: DNN library is not found.
```
Here's my shell.nix: https://gist.github.com/samuela/319059b88a46a994b4c10dfa718f379e. You can reproduce by running:
```
❯ nix-shell shell.nix --run "TF_CPP_MIN_LOG_LEVEL=0 python convbug.py"
```

Anyone have any idea why tensorflow-datasets could be messing up the `dlopen` resolution in jaxlib? We use `patchelf` to rewrite the RPATH in jaxlib... So I don't understand how TF could be screwing this up?
