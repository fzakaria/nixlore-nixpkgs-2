From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant won't start
Date: Thu, 08 Jul 2021 13:38:44 +0000
Message-ID: <129425.c876447265@nixpkgs.nixlore.dev>
In-Reply-To: <129425@nixpkgs.nixlore.dev>
References: <129425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129425#issuecomment-876447265
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed our onboarding situation is not ideal right now and configuring

```
{
  services.home-assistant.config = {
    default_config = {}
    met = {};
  };
}
```

is likely the way to get started. Met is the default weather provider, that is loaded unconditionally during onboarding, but that dependency isn't part of their manifest.

https://github.com/home-assistant/core/blob/933e0161501ffc160fb9009baf0112eabbae17f7/homeassistant/components/onboarding/views.py#L163-L165
