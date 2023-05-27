From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglvnd: fix build with newer clang
Date: Sat, 27 May 2023 12:44:56 +0000
Message-ID: <234117.c1565396515@nixpkgs.nixlore.dev>
In-Reply-To: <234117@nixpkgs.nixlore.dev>
References: <234117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234117#issuecomment-1565396515
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would've been lovely to have that information in the Git commit message as well (so that it's properly documented in the Git history).

I’ll keep that in mind for the next round of PRs fixing other breakage, but shouldn’t the commit be linked back to the PR by GitHub?

> Is the Git commit message subject correct? Does this really fix the build or does it only silence some noisy warnings (as I'd expect from the diff)?

It fails with the following errors, which the additional flag suppresses.

```
libegl.c:257:38: error: incompatible integer to pointer conversion passing 'EGLNativeDisplayType' (aka 'int') to parameter of type 'void *' [-Wint-conversion]
    if (gbmSupported && IsGbmDisplay(display_id)) {
                                     ^~~~~~~~~~
libegl.c:161:38: note: passing argument to parameter 'native_display' here
static EGLBoolean IsGbmDisplay(void *native_display)
                                     ^
libegl.c:260:46: error: incompatible integer to pointer conversion passing 'EGLNativeDisplayType' (aka 'int') to parameter of type 'void *' [-Wint-conversion]
    if (waylandSupported && IsWaylandDisplay(display_id)) {
                                             ^~~~~~~~~~
libegl.c:201:42: note: passing argument to parameter 'native_display' here
static EGLBoolean IsWaylandDisplay(void *native_display)
                                         ^
libegl.c:263:38: error: incompatible integer to pointer conversion passing 'EGLNativeDisplayType' (aka 'int') to parameter of type 'void *' [-Wint-conversion]
    if (x11Supported && IsX11Display(display_id)) {
                                     ^~~~~~~~~~
libegl.c:177:38: note: passing argument to parameter 'dpy' here
static EGLBoolean IsX11Display(void *dpy)
                                     ^
libegl.c:389:55: error: incompatible integer to pointer conversion passing 'EGLNativeDisplayType' (aka 'int') to parameter of type 'void *' [-Wint-conversion]
            return GetPlatformDisplayCommon(platform, display_id, NULL, "eglGetDisplay");
                                                      ^~~~~~~~~~
libegl.c:271:15: note: passing argument to parameter 'native_display' here
        void *native_display, const EGLAttrib *attrib_list,
              ^
libegl.c:396:51: error: incompatible integer to pointer conversion passing 'EGLNativeDisplayType' (aka 'int') to parameter of type 'void *' [-Wint-conversion]
        return GetPlatformDisplayCommon(EGL_NONE, display_id, NULL, "eglGetDisplay");
                                                  ^~~~~~~~~~
libegl.c:271:15: note: passing argument to parameter 'native_display' here
        void *native_display, const EGLAttrib *attrib_list,
              ^
libegl.c:405:47: error: incompatible integer to pointer conversion passing 'EGLNativeDisplayType' (aka 'int') to parameter of type 'void *' [-Wint-conversion]
    return GetPlatformDisplayCommon(platform, display_id, NULL, "eglGetDisplay");
                                              ^~~~~~~~~~
libegl.c:271:15: note: passing argument to parameter 'native_display' here
        void *native_display, const EGLAttrib *attrib_list,
              ^
```
