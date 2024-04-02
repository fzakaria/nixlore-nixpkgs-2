From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: OpenAL fails to initialize, no audio in-game
Date: Tue, 02 Apr 2024 23:17:58 +0000
Message-ID: <206378.c2033269675@nixpkgs.nixlore.dev>
In-Reply-To: <206378@nixpkgs.nixlore.dev>
References: <206378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206378#issuecomment-2033269675
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lambdadog I just tried this and it didn't work for me, in fact it just makes Minecraft instantly crash with
```
java: alsa-oss.c:313: open64: Assertion `fds[fd] == NULL' failed.
Process crashed with exitcode 6.
```

... I wasn't having issues before with the audio for a long while up until [I updated my flake to address that xz backdoor](https://github.com/NovaViper/NixConfig/commit/8c54cb61aa2938e5279a2880c5ed1160d3ce8d66); now the sound isn't work at all for Minecraft with the same error. I'm completely unsure what exactly is causing the problem but trying the `alas-oss` solution didn't work for me 😓 

EDIT: I got it fixed! I had to tell PrismLauncher to update the Java path, doing so fixed the issues!
