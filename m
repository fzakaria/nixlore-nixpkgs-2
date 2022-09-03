From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebot: use FHS env
Date: Sat, 03 Sep 2022 19:04:31 +0000
Message-ID: <189546.c1236183109@nixpkgs.nixlore.dev>
In-Reply-To: <189546@nixpkgs.nixlore.dev>
References: <189546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189546#issuecomment-1236183109
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't looked at this in detail, but I think filebot is using [Lanterna](https://github.com/mabe02/lanterna). Lanterna used to hardcode the path of /bin/stty, but this was fixed at some point: https://github.com/mabe02/lanterna/commit/217bcd24566c51f444d73fcb0e7396db29206e7a
I'm not sure if patching the jar is feasible, but maybe we can update the dependency? I don't have much experience with this.

Edit: According to https://github.com/mabe02/lanterna/issues/519 this fix isn't in a stable release of Lanterna (only master), but there is a system property that can be set (using `java -Dcom.googlecode.lanterna.terminal.UnixTerminal.sttyCommand=/path/to/stty ...`) to override the stty path. It doesn't seem like the version of Lanterna used in filebot supports this property, though. I tried decompiling jar/lanterna.jar in FileBot_4.9.6-portable.tar.xz; it hardcodes /bin/stty:

```java
public abstract class UnixLikeTTYTerminal extends UnixLikeTerminal
{
    ...
    private String getSTTYCommand() {
        return "/bin/stty";
    }
}
```
