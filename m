From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: fix error of gvim when guiSupport = false
Date: Fri, 26 Jun 2020 06:13:35 +0000
Message-ID: <91150.c649993772@nixpkgs.nixlore.dev>
In-Reply-To: <91150@nixpkgs.nixlore.dev>
References: <91150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91150#issuecomment-649993772
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> my current use of this command is guiSupport = "no", so this patch doesn't work for me as-is. The patch expects a "false" string and @teto mentions false bool. What's the canon/proper value here?

A `false` as a boolean doesn't evaluate, but certainly anything different then `"gtk2"` or `"gtk3"` will disable gui support so you are correct that `!= "false"` wasn't good. I've updated the patch to check for either `"gtk2"` or `"gtk3"`.
