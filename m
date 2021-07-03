From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.asdf: 2.7.3 -> 2.8.1
Date: Sat, 03 Jul 2021 14:26:59 +0000
Message-ID: <128992.c873415307@nixpkgs.nixlore.dev>
In-Reply-To: <128992@nixpkgs.nixlore.dev>
References: <128992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128992#issuecomment-873415307
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(can't test on macos due to broken dependency `smbprotocol`)

This breaks `sunpy`'s tests on nixos x86_64 - apparently due to changes in its jsonschema?

```
E           Failed validating 'anyOf' in schema['allOf'][1]['properties']['frame_attributes']['properties']['observer']:
E               {'anyOf': [{'$ref': 'heliographic_stonyhurst-1.0.0'},
E                          {'type': 'string'}]}
E           
E           On instance['frame_attributes']['observer']:
E               {'data': {'components': {'distance': {'unit': 'AU',
E                                                     'value': 0.9833554225272192},
E                                        'lat': {'unit': 'deg',
E                                                'value': -2.982157245087939},
E                                        'lon': {'unit': 'deg',
E                                                'value': 0.0,
E                                                'wrap_angle': {'unit': 'deg',
E                                                               'value': 180.0}}},
E                         'type': 'SphericalRepresentation'},
E                'frame_attributes': {'obstime': '2011-01-01T01:01:01.000',
E                                     'rsun': {'unit': 'km', 'value': 695700.0}}}
```
