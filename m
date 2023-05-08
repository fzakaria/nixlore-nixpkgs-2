From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Mon, 08 May 2023 06:09:59 +0000
Message-ID: <203415.c1537806805@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415#issuecomment-1537806805
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how the machine was created where we observed the failure:
```
resource "google_compute_instance" "runner" {
  name         = "some-machine"
  machine_type = "n2d-highcpu-32"
  zone         = "europe-west1-d"

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-minimal-2204-lts"
      size = 1024
      type = "pd-balanced"
    }
  }

  metadata = {
    enable-oslogin = "TRUE"
  }

  allow_stopping_for_update = true

  network_interface {
    network = "default"
    access_config {
      // Ephemeral IP
    }
  }

  service_account {
    email = "<your-email>"
    scopes = ["cloud-platform"]
  }
}
```
I do think that it would probably also fail for smaller instance sizes because RAM was not the factor here. If you want to test something we can probably arrange some cloud access.
