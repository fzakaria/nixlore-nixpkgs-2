From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: assert hsphfpd to be disabled
Date: Sat, 28 Jan 2023 08:24:39 +0000
Message-ID: <206042.c1407331092@nixpkgs.nixlore.dev>
In-Reply-To: <206042@nixpkgs.nixlore.dev>
References: <206042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206042#issuecomment-1407331092
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure that it is that easy, as `hsphfpd` also provides battery reporting:
> The only possible way how to get audio functionality together with battery
> reporting status and with button press events and also with ability to display
> custom text on embedded headset display is to implement all required AT modem
> commands in one of these applications (which holds AT modem socket) and then
> re-export other functionality to other applications.
>
> But because neither audio server is interested in implementing functions for
> embedded displays, neither power supply daemon is interested in implementing
> audio routing, encoding, decoding and playing functionality, neither input
> layer software is going to process battery and power relayed functionality and
> also it is not up to the modem software to register input devices into kernel
> and process button press events, the only reasonable solution for this problem
> is to provide another software which would own HSP/HFP AT modem connection
> for remote Bluetooth devices and would forward commands, signals and requests
> to appropriate application. And this software is what hsphfpd.

I used to run both of them for a while now and had working audio and battery reporting, but this addition breaks my setup.
