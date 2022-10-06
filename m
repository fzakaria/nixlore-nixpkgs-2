From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bottles: vulkan/dxvk doesnt work on runners
Date: Thu, 06 Oct 2022 18:06:25 +0000
Message-ID: <182539.c1270484695@nixpkgs.nixlore.dev>
In-Reply-To: <182539@nixpkgs.nixlore.dev>
References: <182539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182539#issuecomment-1270484695
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the cause: these hardcoded paths right there: https://github.com/bottlesdevs/Bottles/blob/main/bottles/backend/utils/vulkan.py#L26
With this extra lines in `postPatch`, Vulkan will work on Bottles:
```bash
# (`bottles` instead of `src` in the newer versions)
substituteInPlace src/backend/utils/vulkan.py \
  --replace '/usr' '/run/opengl-driver'
```

I'm not sure if this is the best way to solve it, though.

Tested only on a 64-bit bottle (I don't know if 32-bit bottles need to also link `/run/opengl-driver-32`).

[vkBasalt is also hardcoded like this in the newer versions](https://github.com/bottlesdevs/Bottles/blob/main/bottles/backend/utils/vkbasalt.py#L28).
