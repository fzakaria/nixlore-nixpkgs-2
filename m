From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msmtp: 1.8.20 -> 1.8.22
Date: Fri, 12 Aug 2022 11:34:43 +0000
Message-ID: <186221.rc944377228@nixpkgs.nixlore.dev>
In-Reply-To: <186221.patch.0b41ccd560f5@nixpkgs.nixlore.dev>
References: <186221@nixpkgs.nixlore.dev> <186221.patch.0b41ccd560f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186221#discussion_r944377228
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/msmtp/paths.patch b/pkgs/applications/networking/msmtp/paths.patch
> @@ -1,45 +1,43 @@
> [...]
>     PFX="$('date' +'%Y %d %b %H:%M:%S')"
>                                        # time stamp prefix - "2008 13 Mar 03:59:45 "
> -@@ -155,10 +159,19 @@ log() {
> +@@ -156,10 +159,19 @@ log() {
>       done
>     fi
>   
>  +  if [ "$JOURNAL" == "Y" ]; then

This should use a single equals sign. `[ a = b ]` and `[[ a = b ]]` both mean “are these two strings the same?” `[ a == b ]` also means “are these two strings the same?” `[[ a == b ]]` means “does string `a` match pattern `b`?” (see [this section of Bash’s manual](https://www.gnu.org/software/bash/manual/html_node/Bash-Conditional-Expressions.html)).

I would only use `==` when you actually want to do pattern matching. Doing so is consistent with `msmtpq`’s style. For the most part, [it uses `[ a = b ]`](https://github.com/marlam/msmtp-mirror/blob/8ee1b0e42f4a735c547caed35775cfe858e69d40/scripts/msmtpq/msmtpq#L196). [The only time it uses `==` is in conjunction with `[[` (in a chuck of code that’s commented out).](https://github.com/marlam/msmtp-mirror/blob/8ee1b0e42f4a735c547caed35775cfe858e69d40/scripts/msmtpq/msmtpq#L123)

There’s another if statement that should be changed, but I don’t see it in the diff:

```patch
+    [ "$JOURNAL" == "Y" ] && \
+      echo "exit code= $RC" | systemd-cat -t $NAME -p emerg
```
