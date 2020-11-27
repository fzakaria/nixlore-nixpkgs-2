From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: Switch to Chromium's upstream-info.json
Date: Fri, 27 Nov 2020 11:16:53 +0000
Message-ID: <105054.rc531540037@nixpkgs.nixlore.dev>
In-Reply-To: <105054.rc531351152@nixpkgs.nixlore.dev>
References: <105054@nixpkgs.nixlore.dev> <105054.rc531351152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105054#discussion_r531540037
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/update.py b/pkgs/applications/networking/browsers/chromium/update.py
> @@ -84,7 +98,10 @@ def get_channel_dependencies(channel):
>              # the next one.
>              continue
>  
> -        channel['deps'] = get_channel_dependencies(channel)
> +        channel['deps'] = get_channel_dependencies(channel, channel_name)
> +        if channel_name == 'stable':
> +            channel['chromedriver'] = get_matching_chromedriver(channel['version'])
> +            print(channel['chromedriver'])

Nice catch, thanks! I only had that for debugging purposes and missed it when reviewing the final diff.
