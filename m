From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber completely broke audio and video playback
Date: Tue, 08 Mar 2022 19:14:58 +0000
Message-ID: <163066.c1062115073@nixpkgs.nixlore.dev>
In-Reply-To: <163066@nixpkgs.nixlore.dev>
References: <163066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163066#issuecomment-1062115073
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been having this issue, too, on unstable. What I've noticed is that, on reboot or logout/login, playing a video works just fine the first time. But on the second and subsequent times, video won't play. A stil image from the video is displayed, but the video doesn't play at all. 

Here's what I see with `systemctl --user status wireplumber`: 

```
Mar 08 13:53:56 jon-laptop wireplumber[7089]: Failed to set scheduler settings: Operation not permitted
```

For me, running `systemctl --user stop wireplumber.service` fixes this problem immediately. That is, videos suddenly start playing.
