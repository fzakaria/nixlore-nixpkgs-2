From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Mon, 24 May 2021 16:30:44 +0000
Message-ID: <124181.c847171997@nixpkgs.nixlore.dev>
In-Reply-To: <124181@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#issuecomment-847171997
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any information you can provide on running the software would be useful

Do you mean how to run / test the software?

I guess you would need some of SDRplays software defined radios for that. I've got one of their [RSP1A](https://www.sdrplay.com/rsp1a/) receivers. This API service seems to manage/proxy access to the device (which is connected via USB) and is in turn called by their API library. They also provide a SoapySDR plugin implementation, which uses this API. So to actually do sth. with the device one could for example use the `gqrx` SDR GUI application; or for a trivial use-case just call `SoapySDRUtil --find`.

I don't exactly know the scope of the NixOS documentation or how exactly it is maintained. Would it be desirable to have a section in there, describing how the you need to configure NixOS to actually support SDRplay? Sth. like, but more fleshed out:

 - put `services.sdrplayApi.enable = true;` in your config 
 - add `soapysdr-with-plugins.override { sdrplaySupport = true; }` as an overlay.
