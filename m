From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox "restart required"; "Sorry. We just need to do one small thing to keep going."
Date: Mon, 31 Aug 2020 17:17:33 +0000
Message-ID: <96708.c683914107@nixpkgs.nixlore.dev>
In-Reply-To: <96708@nixpkgs.nixlore.dev>
References: <96708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96708#issuecomment-683914107
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, it turns out I can give you some stderr or whichever, these are triggered immediately on trying to load `file:///`;
```
(/nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/firefox:12751): Gtk-WARNING **: 19:14:36.971: cannot open display: :0
[Parent 28219, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-79.0/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 19
[Parent 28219, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-79.0/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 19
[Parent 28219, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-79.0/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 19
[Parent 28219, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-79.0/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 19
[Parent 28219, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-79.0/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 19
[Parent 28219, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-79.0/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 19

###!!! [Parent][MessageChannel] Error: (msgtype=0x390074,name=PContent::Msg_RegisterBrowsingContextGroup) Channel error: cannot send/recv
                                                                                                                                                                                                                                             

###!!! [Parent][MessageChannel] Error: (msgtype=0x390002,name=PContent::Msg_ConstructBrowser) Channel error: cannot send/recv
                                                                                                                                                                                                                                             

###!!! [Parent][MessageChannel] Error: (msgtype=0x390131,name=PContent::Msg_CommitBrowsingContextTransaction) Channel error: cannot send/recv
                                                                                                                                                                                                                                             
                                                                                                                                                                                                                                             
###!!! [Parent][MessageChannel] Error: (msgtype=0x2100A2,name=PBrowser::Msg_SetWidgetNativeData) Channel error: cannot send/recv                                                              
                                                                                                                                                                                                                                             
                                                                                                                                                                                                                                             
###!!! [Parent][MessageChannel] Error: (msgtype=0x390131,name=PContent::Msg_CommitBrowsingContextTransaction) Channel error: cannot send/recv     
                                                                                                                                                                                                                                            

###!!! [Parent][MessageChannel] Error: (msgtype=0x21006A,name=PBrowser::Msg_InitRendering) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x21009B,name=PBrowser::Msg_SafeAreaInsetsChanged) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x210092,name=PBrowser::Msg_LoadRemoteScript) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x210092,name=PBrowser::Msg_LoadRemoteScript) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x210092,name=PBrowser::Msg_LoadRemoteScript) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x210092,name=PBrowser::Msg_LoadRemoteScript) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x210092,name=PBrowser::Msg_LoadRemoteScript) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x210066,name=PBrowser::Msg_Show) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x21006E,name=PBrowser::Msg_UpdateDimensions) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x210092,name=PBrowser::Msg_LoadRemoteScript) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x210094,name=PBrowser::Msg_SetDocShellIsActive) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0xB9000D,name=PWindowGlobal::Msg_RawMessage) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x210001,name=PBrowser::Msg_AsyncMessage) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x21004E,name=PBrowser::Msg_UpdateEpoch) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x210001,name=PBrowser::Msg_AsyncMessage) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x210054,name=PBrowser::Msg_UpdateEffects) Channel error: cannot send/recv


(/nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/firefox:12758): Gtk-WARNING **: 19:14:38.212: cannot open display: :0

[Parent 28219, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-79.0/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 19
[Parent 28219, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-79.0/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 19
[Parent 28219, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-79.0/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 19
[Parent 28219, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-79.0/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 19
[Parent 28219, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-79.0/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 19
[Parent 28219, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-79.0/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 19

```
It "looks" unrelated though. I mean, obviously it's being displayed on my screen.
