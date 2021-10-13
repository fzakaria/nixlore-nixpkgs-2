From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth Headset Microphone not Recognised
Date: Wed, 13 Oct 2021 04:18:21 +0000
Message-ID: <141428.c941905970@nixpkgs.nixlore.dev>
In-Reply-To: <141428@nixpkgs.nixlore.dev>
References: <141428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141428#issuecomment-941905970
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Monitor of" is actually just what is playing on headphone *output*.

The reason you don't see a real microphone input is that the bluetooth headphone profile is set to 'A2DP Sink'  which only provides a sink (output). 

If you switch the profile (under the configuration tab) to HSP/HFP then you will have both a output and an input but this is a very outdated and low quality way to get bidirectional bluetooth audio.  At least for a long time the high quality bidirectional audio codecs were proprietary and currently none are implemented on Linux.

I think there's some ways to improve the HSP/HFP quality somewhat and there's been some work on implementing better codecs but nothing has materialized enough. I'll try to track down the current discussions and most promising projects.
