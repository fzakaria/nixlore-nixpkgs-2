From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm: support TPM usecases
Date: Sun, 23 Jul 2023 17:38:14 +0000
Message-ID: <229035.c1646901131@nixpkgs.nixlore.dev>
In-Reply-To: <229035@nixpkgs.nixlore.dev>
References: <229035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229035#issuecomment-1646901131
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius Actually, I realized a couple cases where we can't rely on that. 1) If our bash script fails before `exec qemu`, but this is fixable with `trap ... EXIT`. But if qemu fails to start after being exec'd, e.g. because it rejects the cmdline args, it probably won't shutdown swtpm.
