From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betaflight-configurator: 10.7.0 -> 10.7.1
Date: Sun, 28 Nov 2021 15:26:05 +0000
Message-ID: <143545.c981104035@nixpkgs.nixlore.dev>
In-Reply-To: <143545@nixpkgs.nixlore.dev>
References: <143545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143545#issuecomment-981104035
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

__A clue__

I started the configurator using `nwjs-sdk` and opened the dev console using `F12`.

`serial_backend.js:7` emits the following error:
```js
Uncaught ReferenceError: MspHelper is not defined
    at initializeSerialBackend (serial_backend.js:7)
    at main.js:35
    at localization.js:46
    at i18next.min.js:1
    at i18next.min.js:1
    at Object.callback (i18next.min.js:1)
    at i18next.min.js:1
    at Array.forEach (<anonymous>)
    at t.value (i18next.min.js:1)
    at i18next.min.js:1
    at i18next.min.js:1
    at i18nextXHRBackend.min.js:1
    at XMLHttpRequest.r.onreadystatechange (i18nextXHRBackend.min.js:1)
```
Edit 1:

which might be caused by `Uncaught SyntaxError: Unexpected token .` in `MSPHelper.js:1606`, where there is the following line:
```js
        if (dataHandler.callbacks[i]?.code === code) {
```
Edit 2:

This is indeed the error. According to [Mozilla](https://developer.mozilla.org/de/docs/Web/JavaScript/Reference/Operators/Optional_chaining) the `?` operator is experimental. Removing the `?` from the line  1606 in `js/msp/MSPHelper.js` fixes the issue.
