From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: don't leak CAP_SYS_NICE
Date: Sat, 20 Aug 2022 13:13:03 +0000
Message-ID: <185579.c1221312688@nixpkgs.nixlore.dev>
In-Reply-To: <185579@nixpkgs.nixlore.dev>
References: <185579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185579#issuecomment-1221312688
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kwin still wants the capability in order to be able to set real-time scheduling priority for itself (why it can't use rtkit for that I don't know). But to be honest, I don't know why removing the patch did not break the build, since the setcap is still there in the kwin source.
