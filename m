From: "rollschild" <rollschild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No vimPlugins on unstable channel?
Date: Wed, 09 Jun 2021 01:42:25 +0000
Message-ID: <125898.c857306105@nixpkgs.nixlore.dev>
In-Reply-To: <125898@nixpkgs.nixlore.dev>
References: <125898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125898#issuecomment-857306105
X-GitHub-Login: rollschild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. I figured it out. It turned out that in addition to the issue @teto mentioned, there was also an error in my `customRC` for NeoVim. So somehow it no longer recognizes 
```
colorscheme gruvbox
```
So I had to delete this line and add one more line:
```
autocmd vimenter * ++nested colorscheme gruvbox
```
to `customRC`, based on the official [installation guide](https://github.com/morhetz/gruvbox/wiki/Installation), and it got rid of the error. 

Thanks for all the help! Closing this issue for now.
