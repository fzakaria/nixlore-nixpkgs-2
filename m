From: "Zylanx" <Zylanx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp-roslyn: Can't find dotnet runtime
Date: Mon, 14 Aug 2023 09:44:47 +0000
Message-ID: <249075.c1677014818@nixpkgs.nixlore.dev>
In-Reply-To: <249075@nixpkgs.nixlore.dev>
References: <249075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249075#issuecomment-1677014818
X-GitHub-Login: Zylanx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your fix worked because, because the original code is checking whether you have dotnet installed by checking whether `command -v dotnet &>/dev/null` has an exit code of 0 (which it does, if it is installed). But if you change it to `dotnet &>/dev/null`, it will always have exit code that is not 0 (because running `dotnet` is not correct by itself), thus making it think you don't have it installed, which means it will use the hardcoded dotnet 6 version instead.

Yeah, I just stumbled upon it while copy pasting the script manually, I didn't take the time to understand what was happening, still new to shell-scripts.

Thanks for hopefully finding a solution!
