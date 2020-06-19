From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.11.6 -> 1.12.0
Date: Fri, 19 Jun 2020 09:59:06 +0000
Message-ID: <91069.c646549316@nixpkgs.nixlore.dev>
In-Reply-To: <91069@nixpkgs.nixlore.dev>
References: <91069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91069#issuecomment-646549316
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh wow, why would I want to disable the minimum key size check? oO.

@flokli You would not disable the key size check but the algorithm, see https://github.com/go-gitea/gitea/issues/11417#issuecomment-629565085 and https://github.com/go-gitea/gitea/blob/master/custom/conf/app.example.ini#L356-L361

So if you'd want to disable the use of say rsa keys, you would put an entry like this in the config: `RSA = -1`. The fix in the release fixes that because it was not working.

v1.11.7 has also been released, we should probably put that in stable instead. Though now with 1.12.0 release that's not getting updates for a long time.
