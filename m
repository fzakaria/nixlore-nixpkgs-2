From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: use __noChroot to avoid permission errors
Date: Sat, 29 Apr 2023 05:45:16 +0000
Message-ID: <228696.r1406884038@nixpkgs.nixlore.dev>
In-Reply-To: <228696@nixpkgs.nixlore.dev>
References: <228696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228696#pullrequestreview-1406884038
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The check was added in https://github.com/NixOS/nixpkgs/commit/5b0ca88d97d005a73a2be38e7a521af70875a718 but I don't entirely understand it. Shouldn't it be a runtime check? Whether the version is the correct one or not depends on the runtime environment, not the build time environment, as the derivation's output is symlinks to the default installation directories, not hardlinks to specific files at build time.

@svanderburg is the check at build time intentional?
