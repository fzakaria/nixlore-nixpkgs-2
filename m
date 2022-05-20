From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google API key used in Chromium (and Firefox) does not work
Date: Fri, 20 May 2022 12:41:15 +0000
Message-ID: <173758.c1132856489@nixpkgs.nixlore.dev>
In-Reply-To: <173758@nixpkgs.nixlore.dev>
References: <173758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173758#issuecomment-1132856489
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Request
```console
❯ http post https://www.googleapis.com/geolocation/v1/geolocate\?key\=AIzaSyDGi15Zwl11UNe6Y-5XW_upsfyw31qwZPI -v
POST /geolocation/v1/geolocate?key=AIzaSyDGi15Zwl11UNe6Y-5XW_upsfyw31qwZPI HTTP/1.1
Accept: */*
Accept-Encoding: gzip, deflate, br
Connection: keep-alive
Content-Length: 0
Host: www.googleapis.com
User-Agent: HTTPie/3.1.0
```

##### Response header
```console
HTTP/1.1 403 Forbidden
Alt-Svc: h3=":443"; ma=2592000,h3-29=":443"; ma=2592000,h3-Q050=":443"; ma=2592000,h3-Q046=":443"; ma=2592000,h3-Q043=":443"; ma=2592000,quic=":443"; ma=2592000; v="46,43"
Cache-Control: private
Content-Encoding: gzip
Content-Type: application/json; charset=UTF-8
Date: Fri, 20 May 2022 12:39:33 GMT
Server: scaffolding on HTTPServer2
Transfer-Encoding: chunked
Vary: Origin, X-Origin, Referer
X-Content-Type-Options: nosniff
X-Frame-Options: SAMEORIGIN
X-XSS-Protection: 0
```

###### Response body
```json
{
    "error": {
        "code": 403,
        "details": [
            {
                "@type": "type.googleapis.com/google.rpc.Help",
                "links": [
                    {
                        "description": "Google developers console API activation",
                        "url": "https://console.developers.google.com/apis/api/geolocation.googleapis.com/overview?project=404761575300"
                    }
                ]
            },
            {
                "@type": "type.googleapis.com/google.rpc.ErrorInfo",
                "domain": "googleapis.com",
                "metadata": {
                    "consumer": "projects/404761575300",
                    "service": "geolocation.googleapis.com"
                },
                "reason": "SERVICE_DISABLED"
            }
        ],
        "errors": [
            {
                "domain": "usageLimits",
                "extendedHelp": "https://console.developers.google.com",
                "message": "Geolocation API has not been used in project 404761575300 before or it is disabled. Enable it by visiting https://console.developers.google.com/apis/api/geolocation.googleapis.com/overview?project=404761575300 then retry. If you enabled this API recently, wait a few minutes for the action to propagate to our systems and retry.",
                "reason": "accessNotConfigured"
            }
        ],
        "message": "Geolocation API has not been used in project 404761575300 before or it is disabled. Enable it by visiting https://console.developers.google.com/apis/api/geolocation.googleapis.com/overview?project=404761575300 then retry. If you enabled this API recently, wait a few minutes for the action to propagate to our systems and retry.",
        "status": "PERMISSION_DENIED"
    }
}
```
