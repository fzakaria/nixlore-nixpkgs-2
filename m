From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: drm/amdgpu crashes on suspend in none+xmonad session
Date: Sat, 23 Jan 2021 12:39:55 +0000
Message-ID: <109048.c765966977@nixpkgs.nixlore.dev>
In-Reply-To: <109048@nixpkgs.nixlore.dev>
References: <109048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109048#issuecomment-765966977
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Emantor. Yes I was looking there prior to opening the issue. There are several bugs reported around resuming from suspend. I'm holding back from reporting until I know more about the root of the problem. The most interesting thing is that this doesn't happen in plasma5 so I'm hoping to find a workaround that would help explain what is going on.

My theory is that the problem is the `Some devices failed to suspend, or early wake event detected`. I think amdgpu crashes when this occurs but doesn't crash if full suspend cycle happens. I have a feeling that plasma might have workaround to unload some modules prior to suspend like [this](https://gist.github.com/mauron85/f764c88d2dc47af157487a7a318dd35b) or [this](https://gist.github.com/ioggstream/8f380d398aef989ac455b93b92d42048) which prevent the crash.

I'm keeping this issue open because I think there might be nixos specific workaround here.
