From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Sun, 17 Oct 2021 08:37:08 +0000
Message-ID: <107056.c945073603@nixpkgs.nixlore.dev>
In-Reply-To: <107056@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#issuecomment-945073603
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `netcdf` error happens to be more simple than I have thought. NetCDF simply requires the HDF5 API version to default to 1.10. There's nothing to do with MPI.

As HDF5 API v1.10 and v1.12 are not fully compatible, I add as switch for the choice (i. e. `useHdf5v110Api`), and notify the user (in the comment) to switch `enableNetCDF` off when they want to switch `useHdf5v110Api` off.

This package is ready to go.
