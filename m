From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fcitx5: 5.0.4 -> 5.0.5
Date: Mon, 08 Mar 2021 08:58:05 +0000
Message-ID: <115386.rc589260951@nixpkgs.nixlore.dev>
In-Reply-To: <115386.rc589252696@nixpkgs.nixlore.dev>
References: <115386@nixpkgs.nixlore.dev> <115386.rc589252696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115386#discussion_r589260951
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/update.py b/pkgs/tools/inputmethods/fcitx5/update.py
> @@ -12,8 +12,7 @@
>  OWNER = "fcitx"
>  
>  def get_latest_tag(repo, owner=OWNER):
> -    r = requests.get( 'https://api.github.com/repos/{}/{}/tags'.format(owner,repo)
> -                    , auth=('poscat', 'db5e6fd16d0eb8c36385d3d944e058a1178b4265'))

It seems that GitHub scans commits for API tokens and revokes those found :facepalm:. The reason I added the token initially is that I was hitting the rate limit (due to debugging). Now that I no longer need to debug the script, I shouldn't be hitting the rate limit anymore.
