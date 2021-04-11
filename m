From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pure Data crashes when attempting to connect to Jack via Pipewire
Date: Sun, 11 Apr 2021 16:51:10 +0000
Message-ID: <118835.c817337360@nixpkgs.nixlore.dev>
In-Reply-To: <118835@nixpkgs.nixlore.dev>
References: <118835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118835#issuecomment-817337360
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems to have fixed it!

More specifically, I changed the length of that temporary name char array from 100 to 128 and I'm no longer getting a crash when I select "Media -> jack". Pure data now shows up in the qjackctl graph and I can route audio etc as expected.

I'll close this in favour of opening a patch upstream, though with a better solution than just changing the magical length value.

I originally assumed this must be something to do with pipewire configuration, as I have run pure data on this device with JACK in the past before. However if I recall correctly, when I used to run JACK standalone (not via pipewire) it did not pick up as many clients as it does now with pipewire, so I never ran into this client name length issue in the past. Thanks anyways @jansol!
