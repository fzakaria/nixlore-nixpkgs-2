From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: remove nss from LD_LIBRARY_PATH
Date: Mon, 12 Sep 2022 03:29:38 +0000
Message-ID: <186603.c1243176130@nixpkgs.nixlore.dev>
In-Reply-To: <186603@nixpkgs.nixlore.dev>
References: <186603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186603#issuecomment-1243176130
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, adding `--add-needed libXss.so` to the patchelf invocation makes it find it. Do we want to do that for those libs or keep them in LD_LIBRARY_PATH?

Sounds like we wanna `patchelf` instead of depending on `LD_LIBRARY_PATH` so that Firefox cannot inherit that from the environment.
