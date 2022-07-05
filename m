From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: 2.2.3 -> 2.2.4; workaround webkit sandbox crash
Date: Tue, 05 Jul 2022 17:01:44 +0000
Message-ID: <180238.c1175296020@nixpkgs.nixlore.dev>
In-Reply-To: <180238@nixpkgs.nixlore.dev>
References: <180238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180238#issuecomment-1175296020
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into the following error(s) on every action, even after removing `~/.cache/nyxt` and even `~/.config/nyxt` using `nix run github:sternenseemann/nixpkgs/nyxt-2.2.4#nyxt`:
```
Error sending IPC message: Socket operation on non-socket
```
I could load the tabs I'd opened the time before, but couldn't, for instance, `C-l`.

Update: after removing every remaining piece of state I could find (`~/.local/share/nyxt`, `~/.cache/nyxt`) I could start 2.2.4 but I now get the following when trying `C-l` to load a page, pretty much immediately after startup:
```
<INFO> [19:00:29] Listening to socket "/run/user/1000/nyxt/nyxt.socket".
Nyxt version 2.2.4
Could not determine the accessibility bus address
Error sending IPC message: Bad file descriptor
<WARN> [19:00:32] Warning: Web process terminated for buffer  (opening ) because it crashed
<WARN> [19:00:32] Warning: Error in signal thread: There is no applicable method for the generic function
  #&lt;STANDARD-GENERIC-FUNCTION HISTORY-TREE:OWNERS (1)&gt;
when called with arguments
  (NIL).
See also:
  The ANSI Standard, Section 7.6.6
<WARN> [19:00:32] Warning: JavaScript error: GError: Domain: "WebKitJavascriptError", Code: 699, Message: 
<WARN> [19:00:32] Warning: JavaScript error: GError: Domain: "WebKitJavascriptError", Code: 699, Message: 
<WARN> [19:00:32] Warning: JavaScript error: GError: Domain: "WebKitJavascriptError", Code: 699, Message: 
<WARN> [19:00:32] Warning: JavaScript error: GError: Domain: "WebKitJavascriptError", Code: 699, Message: 
WARNING:
   Error on separate prompter thread: The value
                                        NIL
                                      is not of type
                                        STRING
                                      when binding STRING
<WARN> [19:00:32] Warning: JavaScript error: GError: Domain: "WebKitJavascriptError", Code: 699, Message: 
```
(I have to run `nyxt` with compositing disabled, that is `WEBKIT_DISABLE_COMPOSITING_MODE=1` for my nvidia gpu).

Could anyone else check if they're having the same problem? I've checked back and 2.2.3 doesn't behave this way for me.
