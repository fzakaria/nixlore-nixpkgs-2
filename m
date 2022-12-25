From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svt-av1: 1.2.1 -> 1.4.1
Date: Sun, 25 Dec 2022 01:06:20 +0000
Message-ID: <207624.c1364604352@nixpkgs.nixlore.dev>
In-Reply-To: <207624@nixpkgs.nixlore.dev>
References: <207624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207624#issuecomment-1364604352
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the errors from ``nixpkgs-review`` seem to be related to the change.

~~cc @jshcmpbll  (For ``obs-ndi``, there is no maintainer for ``ndi``)~~
```console
In order to use NDI SDK version 5.5.2, you need to comply with
NewTek's license and download the appropriate Linux tarball from:

  https://ndi.tv/sdk/

Once you have downloaded the file, please use the following command and
re-run the installation:

  $ nix-prefetch-url file://$PWD/Install_NDI_SDK_v5_Linux.tar.gz
```
~~``ndi`` is a dependency of ``obs-ndi``.~~
My bad, I should have read the package correctly, this is intended behavior.

cc @jonringer @puffnfresh  @ck3d
``onnxruntime`` fails because of ``dnnl``. (``oneDNN``?) (i.e: ``'struct dnnl::memory::desc' has no member named 'dims'``)
``onnxruntime`` is a dependency of ``obs-backgroundremoval``.

cc @balsoft
``olive-editor`` fails because of something to do with qt. (i.e: ``aggregate 'QPainterPath path' has incomplete type and cannot be defined``)

cc @onny
``dm-sonnet`` tries to import ``tensorflow`` and does not succeed.
