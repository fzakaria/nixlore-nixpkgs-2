From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Fri, 24 Mar 2023 06:43:36 +0000
Message-ID: <222236.c1482329978@nixpkgs.nixlore.dev>
In-Reply-To: <222236@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#issuecomment-1482329978
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I want to elaborate one last time why people like me are upset and where the hostility comes from, and I still am sorry for my initial lashout:

1. After an upgrade fonts started looking severely degraded.
2. The notice of `hardware.video.hidpi.enable` being replaced with `optimizeForVeryHighDPI` suggested that this might be the issue - but replacing it and setting it to true had no effect - and yes, I totally did not expect that setting it to _false_ will fix the issue, and especially since `hardware.video.hidpi.enable = true` did many various things in the past (that was the point!) you wouldn't really want to set it to false and find out that potentially various bits throughout the system are now different.
3. You find this thread, people have the same problem, but @K900 is super-dismissive in what looks like protecting his questionable at that point contribution - saying things like "you don't like my change you disable it", "it's all personal preference and it's subjective", "for my small display it makes things worse" and outright false "the setting didn't break anything".
4. We are hostile because you don't listen to us and your responses are downright passive-aggressive - while ideally you'd retract the change and do more testing as other people already suggested; and replying with "this is your personal taste, shut up and accept this untested change nobody really agreed on" is not something that should be _acceptable_ in my opinion. ~~And then because we were pissed and used agressive language you have leverage in playing the victim card, oh well, I should've been smarter and calmer.~~

The entire issue boils down to the fact that in NixOS documentation with _no upstream documentation link_ someone sometime [wrote](https://nixos.org/manual/nixos/unstable/options.html#opt-fonts.fontconfig.antialias) that antialias has no effect on hidpi screens, which seems to be more or less just wrong.

I can see that for subpixel filter, but changing the default antialias setting depending on what was `hardware.video.hidpi.enable` option seems dubious.

Another thing is that you keep saying "nobody agrees on _their preference_, so we're just removing this option" - while this actually makes total sense, because antialiasing will stay on by default and someone who actually cares about that can disable subpixel filtering or even aliasing too directly, but I think that this needs correction to "a lot of people agree that antialias should not have been disabled, but you _personally_ disagree"
