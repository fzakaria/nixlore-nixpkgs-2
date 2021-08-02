From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox 6.1.22 fails to load libpulse.so
Date: Mon, 02 Aug 2021 10:55:41 +0000
Message-ID: <123851.c890929628@nixpkgs.nixlore.dev>
In-Reply-To: <123851@nixpkgs.nixlore.dev>
References: <123851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123851#issuecomment-890929628
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The assertion that triggers (at least in my case with 6.1.26) is in
```c++
RTDECL(int) RTLdrLoadSystemEx(const char *pszFilename, uint32_t fFlags, PRTLDRMOD phLdrMod)
{
    LogFlow(("RTLdrLoadSystemEx: pszFilename=%p:{%s} fFlags=%#RX32 phLdrMod=%p\n", pszFilename, pszFilename, fFlags, phLdrMod));

    /*
     * Validate input.
     */
    AssertPtrReturn(phLdrMod, VERR_INVALID_PARAMETER);
    *phLdrMod = NIL_RTLDRMOD;
    AssertPtrReturn(pszFilename, VERR_INVALID_PARAMETER);
    AssertMsgReturn(!RTPathHasPath(pszFilename), ("%s\n", pszFilename), VERR_INVALID_PARAMETER); // <--

```
Apparently, VirtualBox expects just a filename here, but in my NixOS-local build, the `pszFilename` points to a full path to `libpulse.so.0` in the nix store.

With more recent VirtualBox versions, ALSA suffers from the same issue.
