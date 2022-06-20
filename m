From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Mon, 20 Jun 2022 02:29:14 +0000
Message-ID: <158486.c1159899839@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1159899839
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we really need all of them or could we for example drop the legacy one without problems?

When I made this PR, Apptainer 1.0.0 hasn't been officially released yet, and the official upstream suggests users to stay on apptainer/singularity for production use.

Now that Apptainer 1.0.2 has been released, and it would be okay to drop `singularity-legacy`. However, it comes with a risk of backward incompatibility (at least no *full* backward compatibility is guarenteed after dropping).

Another choice to make is which package to make attribute `singularity` point to. Should we simply drop this attribute and ask users to specify the upstream explicitly?

By the way, should we just remove "$out/bin/run-singularity"?

Each Singularity / Apptainer image file (.sif) has an shebang that read
```
#!/usr/bin/env run-singularity
```
and the content of run-singularity is merely
```sh
# COPYRIGHT NOTICE
# ...
exec /usr/bin/singularity --quiet run "$@"
exit 255
```
Executing an image file directly is not documented as a way to run an image.

If we remove the "$out/bin/run-singularity", users could install `singularity-ce` and `apptainer` side-by-side without conflict, but that's a potentially backward-incompatible change if someone happens to execute the image directly.
