From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode: fix update script
Date: Mon, 25 Jan 2021 22:12:17 +0000
Message-ID: <110096.rc564079032@nixpkgs.nixlore.dev>
In-Reply-To: <110096.rc563334370@nixpkgs.nixlore.dev>
References: <110096@nixpkgs.nixlore.dev> <110096.rc563334370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110096#discussion_r564079032
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/update-vscode.sh b/pkgs/applications/editors/vscode/update-vscode.sh
> @@ -16,8 +16,7 @@ fi
> 
>  # VSCode
> 
> -VSCODE_VER=$(curl -s -L "https://code.visualstudio.com/Download" | grep "is now available" | awk -F'' '{print $1}' | awk -F'>' '{print $NF}')
> -VSCODE_VER=$(curl -s -L "https://code.visualstudio.com/updates/v${VSCODE_VER/./_}" | grep "Downloads:" | awk -F'code.visualstudio.com/' '{print $2}' | awk -F'/' '{print $1}')
> +VSCODE_VER=$(curl --silent https://api.github.com/repos/Microsoft/vscode/releases/latest | jq --raw-output .tag_name)

Oh, good point @bjornfor ! Fixed in edfc4d1.
