From: "aaronchall" <aaronchall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: 2111 -> 2203
Date: Tue, 12 Jul 2022 03:30:15 +0000
Message-ID: <167563.c1181273870@nixpkgs.nixlore.dev>
In-Reply-To: <167563@nixpkgs.nixlore.dev>
References: <167563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167563#issuecomment-1181273870
X-GitHub-Login: aaronchall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can attest to ThePyrotechnic's kind of experience on the settings menu, but I don't ever toggle anything there and I try not to touch that window now. So I suppose I'm working around it. If anything we should push this feedback upstream.

Other feedback: I've been using this with i3 and today I tried switching to sway, and I got a warning message (it looked like an error message) when launching saying something about X not being available and it not supporting anything else, but it did launch and it seems to be working perfectly fine. Perhaps that's wayland supporting X protocols?

I also recently started using pipewire, and today I added wireplumber as I'm attempting to use sway, and from what I'm gathering wireplumber is the way forward right now for session managers. I've been having trouble sorting out exactly which pipewire settings to enable and I had to do a few reboots today to get my audio interface set as the default audio device. Notably I had trouble with `services.pipewire.systemWide = true;`. 

Audio now seems to be working fine, and my current audio config looks like this:

```
   services.pipewire = {
     enable = true;
     #systemWide = true; # not well supported.
     alsa.enable = true;
     #alsa.support32Bit = true; # commented just to try it and the commenting wound up in my working set...
     pulse.enable = true;
     jack.enable = true;
     wireplumber.enable = true;
   };
```

I have also had consistent issues with audio stutter, but this seems to be an issue coming from the server, and when I closed Skype on my Windows desktop I discovered a noticeable improvement in the audio stutter.
