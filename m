From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Sat, 11 May 2024 10:19:03 +0000
Message-ID: <199024.c2105665168@nixpkgs.nixlore.dev>
In-Reply-To: <199024@nixpkgs.nixlore.dev>
References: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024#issuecomment-2105665168
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did try nouveau at first and it worked, but even normal web browsing felt noticeably sluggish (it's a 4K monitor, I guess it's just a lot of pixels to push around).
> 
> I didn't know about the pci powerstate thing, though. As I understand it, nouveau runs the dgpu at a fixed low clock speed, and the proprietary driver can adjust it? But you're saying I can just set it to a fixed higher speed and things will be faster? I'm usually plugged in and don't mind some extra power consumption, so that sounds promising for my situation.

Yeah so as far as I understand it, if the firmware uploaded is signed the GPU will kick in self reclocking mechanisms and just do it itself. If its not signed you have to do it manually. You want to change the `pstate` somewhere in `/sys`.

But you'd be much better of joining the #nouveau IRC channel, i think its on libera. Im not a nouveau or mesa developer, or a linux kernel developer, im just someone who's been hanging out there for a few months so I have some information but I cant give much details especially as i havent tried reclocking manually yet.
